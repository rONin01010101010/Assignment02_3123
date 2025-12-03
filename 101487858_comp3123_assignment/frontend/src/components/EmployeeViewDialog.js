import React from 'react';
import {
  Dialog,
  DialogTitle,
  DialogContent,
  DialogActions,
  Button,
  Grid,
  Typography,
  Avatar,
  Box,
  Divider,
} from '@mui/material';
import {
  Email,
  Work,
  Business,
  AttachMoney,
  CalendarToday,
} from '@mui/icons-material';

const EmployeeViewDialog = ({ open, onClose, employee, getImageUrl }) => {
  if (!employee) return null;

  const formatDate = (dateString) => {
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
    });
  };

  return (
    <Dialog open={open} onClose={onClose} maxWidth="sm" fullWidth>
      <DialogTitle>Employee Details</DialogTitle>
      <DialogContent>
        <Box display="flex" flexDirection="column" alignItems="center" mb={3}>
          <Avatar
            src={getImageUrl(employee.profilePicture)}
            sx={{ width: 120, height: 120, mb: 2 }}
          >
            {employee.firstName[0]}{employee.lastName[0]}
          </Avatar>
          <Typography variant="h5" gutterBottom>
            {employee.firstName} {employee.lastName}
          </Typography>
        </Box>

        <Divider sx={{ mb: 2 }} />

        <Grid container spacing={2}>
          <Grid item xs={12}>
            <Box display="flex" alignItems="center" gap={1}>
              <Email color="action" />
              <Box>
                <Typography variant="caption" color="text.secondary">
                  Email
                </Typography>
                <Typography variant="body1">{employee.email}</Typography>
              </Box>
            </Box>
          </Grid>

          <Grid item xs={12}>
            <Box display="flex" alignItems="center" gap={1}>
              <Work color="action" />
              <Box>
                <Typography variant="caption" color="text.secondary">
                  Position
                </Typography>
                <Typography variant="body1">{employee.position}</Typography>
              </Box>
            </Box>
          </Grid>

          <Grid item xs={12}>
            <Box display="flex" alignItems="center" gap={1}>
              <Business color="action" />
              <Box>
                <Typography variant="caption" color="text.secondary">
                  Department
                </Typography>
                <Typography variant="body1">{employee.department}</Typography>
              </Box>
            </Box>
          </Grid>

          <Grid item xs={12}>
            <Box display="flex" alignItems="center" gap={1}>
              <AttachMoney color="action" />
              <Box>
                <Typography variant="caption" color="text.secondary">
                  Salary
                </Typography>
                <Typography variant="body1">
                  ${employee.salary.toLocaleString()}
                </Typography>
              </Box>
            </Box>
          </Grid>

          <Grid item xs={12}>
            <Box display="flex" alignItems="center" gap={1}>
              <CalendarToday color="action" />
              <Box>
                <Typography variant="caption" color="text.secondary">
                  Date of Joining
                </Typography>
                <Typography variant="body1">
                  {formatDate(employee.dateOfJoining)}
                </Typography>
              </Box>
            </Box>
          </Grid>

          <Grid item xs={12}>
            <Box display="flex" alignItems="center" gap={1}>
              <CalendarToday color="action" />
              <Box>
                <Typography variant="caption" color="text.secondary">
                  Created At
                </Typography>
                <Typography variant="body1">
                  {formatDate(employee.createdAt)}
                </Typography>
              </Box>
            </Box>
          </Grid>

          {employee.updatedAt && employee.updatedAt !== employee.createdAt && (
            <Grid item xs={12}>
              <Box display="flex" alignItems="center" gap={1}>
                <CalendarToday color="action" />
                <Box>
                  <Typography variant="caption" color="text.secondary">
                    Last Updated
                  </Typography>
                  <Typography variant="body1">
                    {formatDate(employee.updatedAt)}
                  </Typography>
                </Box>
              </Box>
            </Grid>
          )}
        </Grid>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose} variant="contained">
          Close
        </Button>
      </DialogActions>
    </Dialog>
  );
};

export default EmployeeViewDialog;
